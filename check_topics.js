require('dotenv').config();
const { createClient } = require('@supabase/supabase-js');

const supabase = createClient(process.env.SUPABASE_URL, process.env.SUPABASE_ANON_KEY);

async function check() {
  // Check topics matching Quantitative Aptitude
  const { data: topics, error } = await supabase
    .from('topics')
    .select('*')
    .or('name.eq.Quantitative Aptitude,subject.eq.Quantitative Aptitude');
    
  console.log('Matched Topics:', topics);
  
  // Test the RPC directly
  const { data: rpcData, error: rpcError } = await supabase.rpc('generate_sectional_mock', {
    p_subject: 'Quantitative Aptitude',
    p_limit: 5,
    p_tag: null
  });
  
  console.log('RPC Error:', rpcError);
  console.log('RPC Returned count:', rpcData?.length);
  if (rpcData && rpcData.length > 0) {
    console.log('Sample question section_name:', rpcData[0].section_name);
    console.log('Sample question topics object:', rpcData[0].topics);
  }
}

check();
