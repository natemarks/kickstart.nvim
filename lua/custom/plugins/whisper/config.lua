local M = {}

function M.setup()
  local whisper = require 'whisper'
  whisper.setup {
    -- Point to your downloaded model from whisper.cpp build
    model_path = vim.fn.expand '~/whisper.cpp/models/ggml-base.en.bin',

    -- Alternative smaller/faster model:
    -- model_path = vim.fn.expand('~/whisper.cpp/models/ggml-tiny.en.bin'),

    -- Alternative larger/more accurate model:
    -- model_path = vim.fn.expand('~/whisper.cpp/models/ggml-small.en.bin'),

    -- Whisper processing parameters
    -- whisper-stream writes one line per step, and each line re-transcribes the whole
    -- sliding window. With step_ms < length_ms the windows overlap, so lines repeat each
    -- other and older audio falls out of the window. Keeping step_ms == length_ms makes
    -- every line a distinct chunk, so nothing is duplicated or lost between lines.
    -- Tradeoff: speech after the last chunk boundary is dropped when recording stops;
    -- lower both values together (e.g. 5000) to lose less.
    step_ms = 8000, -- Transcribe a new chunk every 8 seconds
    length_ms = 8000, -- Must equal step_ms (no overlap between chunks)
    vad_thold = 0.6, -- Voice activity detection threshold (0.0-1.0)
    language = 'en',
    threads = 4,

    -- Streaming mode: insert each new line as it appears. Non-streaming mode only
    -- inserts the LAST line of the output file, which is just the final chunk.
    enable_streaming = true,
    poll_interval_ms = 4000, -- How often to check for new lines
    filter_markers = true, -- Remove [BLANK_AUDIO], (beeping), etc.
  }

  -- Override: Prevent trigger key insertion in insert mode
  -- This patches the audio module after whisper.setup() has run
  local audio = require 'whisper.audio'
  if audio and audio.start_recording then
    local original_start_recording = audio.start_recording
    audio.start_recording = function(config)
      original_start_recording(config)

      -- Re-map the insert mode trigger to not insert the key
      if config and config.trigger_key then
        local trigger_key = config.trigger_key
        -- Find the current buffer
        local buf = vim.api.nvim_get_current_buf()
        -- Override the insert mode mapping
        vim.keymap.set('i', trigger_key, function()
          require('whisper.audio').manual_trigger_insertion()
          return '' -- Don't insert the trigger key
        end, { buffer = buf, expr = true, desc = 'Whisper: manual trigger (no key insertion)' })
      end
    end
  end
end

return M
