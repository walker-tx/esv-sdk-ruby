# typed: true
# frozen_string_literal: true


class Esv::Models::Errors::Error
  extend ::Crystalline::MetadataFields::ClassMethods
end


class Esv::Models::Errors::Error
  def code(); end
  def code=(str_); end
  def message(); end
  def message=(str_); end
  def details(); end
  def details=(str_); end
  def raw_response(); end
  def raw_response=(str_); end
end