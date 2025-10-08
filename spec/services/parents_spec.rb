require "#{ROOT}/app/parents"
require "#{ROOT}/app/location"

RSpec.describe App::Parents do
  let(:seed) do
    [
      { id: 1 },
      { id: 2, parent_id: 1 },
      { id: 3, parent_id: 2 },
      { id: 4, parent_id: 3 },
      { id: 5, parent_id: 1 },
      { id: 6 },
      { id: 7, parent_id: 2 }
    ]
  end
  let(:parents_with_self) do
    {
      1 => [1],
      2 => [2, 1],
      3 => [3, 2, 1],
      4 => [4, 3, 2, 1],
      5 => [5, 1],
      6 => [6],
      7 => [7, 2, 1]
    }
  end

  shared_examples 'parents' do |parents_proc, model: App::Location|
    before do
      model.delete_all
      model.create!(seed)
    end

    it 'returns correct records' do
      for record_id, result_ids in parents_with_self
        expected_records = model.where(id: result_ids)
        result_records = parents_proc.call(model.find(record_id))

        expect(result_records).to contain_exactly(*expected_records)
      end
    end
  end

  describe '.via_orm' do
    it_behaves_like 'parents', ->(record) { described_class.via_orm(record) }
  end

  describe '.via_sql' do
    it_behaves_like 'parents', ->(record) { described_class.via_sql(record) }
  end
end
