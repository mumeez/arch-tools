;; -*- lexical-binding: t; -*-

;; Basic mu4e configuration
(after! mu4e
  (setq mu4e-maildir "~/Maildir"
        mu4e-sent-folder "/sent"
        mu4e-drafts-folder "/drafts"
        mu4e-trash-folder "/trash"
        mu4e-refile-folder "/archive"
        mu4e-get-mail-command "mbsync -a"
        mu4e-update-interval 300
        mu4e-compose-signature-auto-include nil
        mu4e-view-show-addresses t
        mu4e-view-show-images t
        mu4e-headers-auto-update t
        mu4e-compose-format-flowed t))