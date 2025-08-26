const express = require('express');
const router = express.Router();
router.get('/dashboard', (req,res)=>res.json({admin:'Dashboard placeholder'}));
module.exports = router;
