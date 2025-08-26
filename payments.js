const express = require('express');
const router = express.Router();
router.post('/pay', (req,res)=>res.json({message:'Payment API placeholder'}));
module.exports = router;
