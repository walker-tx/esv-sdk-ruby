# typed: true
# frozen_string_literal: true


class Esv::Models::Operations::GetPassageTextRequest
  extend ::Crystalline::MetadataFields::ClassMethods
end


class Esv::Models::Operations::GetPassageTextRequest
  def query(); end
  def query=(str_); end
  def include_passage_references(); end
  def include_passage_references=(str_); end
  def include_verse_numbers(); end
  def include_verse_numbers=(str_); end
  def include_first_verse_numbers(); end
  def include_first_verse_numbers=(str_); end
  def include_footnotes(); end
  def include_footnotes=(str_); end
  def include_footnote_body(); end
  def include_footnote_body=(str_); end
  def include_headings(); end
  def include_headings=(str_); end
  def include_short_copyright(); end
  def include_short_copyright=(str_); end
  def include_copyright(); end
  def include_copyright=(str_); end
  def include_passage_horizontal_lines(); end
  def include_passage_horizontal_lines=(str_); end
  def include_heading_horizontal_lines(); end
  def include_heading_horizontal_lines=(str_); end
  def horizontal_line_length(); end
  def horizontal_line_length=(str_); end
  def include_selahs(); end
  def include_selahs=(str_); end
  def indent_using(); end
  def indent_using=(str_); end
  def indent_paragraphs(); end
  def indent_paragraphs=(str_); end
  def indent_poetry(); end
  def indent_poetry=(str_); end
  def indent_poetry_lines(); end
  def indent_poetry_lines=(str_); end
  def indent_declares(); end
  def indent_declares=(str_); end
  def indent_psalm_doxology(); end
  def indent_psalm_doxology=(str_); end
  def line_length(); end
  def line_length=(str_); end
end