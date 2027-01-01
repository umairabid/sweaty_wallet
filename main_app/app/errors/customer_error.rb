class CustomerError < ArgumentError
  def initialize(message = 'Incorrect Input')
    super
  end
end
