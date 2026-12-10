import DkLaw.Basic

namespace DkLaw.D.B20190001405
open DkLaw

def law : Law :=
  ⟨"B20190001405", "/eli/lta/2019/14", "BEKH",
   "Bekendtgørelse om fusion af firmapensionskasser", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "237", 1⟩, ⟨"§ 2, stk. 1", "237", 3⟩, ⟨"§ 2, stk. 1", "238", 1⟩, ⟨"§ 2, stk. 1", "239", 1⟩, ⟨"§ 2, stk. 1", "241", 1⟩, ⟨"§ 2, stk. 1", "242", 0⟩, ⟨"§ 2, stk. 1", "243", 0⟩, ⟨"§ 2, stk. 1", "244", 1⟩, ⟨"§ 2, stk. 1", "244", 5⟩, ⟨"§ 2, stk. 1", "245", 1⟩, ⟨"§ 2, stk. 1", "245", 4⟩, ⟨"§ 2, stk. 1", "245", 5⟩, ⟨"§ 2, stk. 1", "245", 6⟩, ⟨"§ 2, stk. 1", "245", 7⟩, ⟨"§ 2, stk. 1", "246", 1⟩, ⟨"§ 2, stk. 1", "246", 4⟩, ⟨"§ 2, stk. 1", "246", 5⟩, ⟨"§ 2, stk. 1", "247", 1⟩, ⟨"§ 2, stk. 2", "239", 1⟩, ⟨"§ 2, stk. 2", "241", 0⟩, ⟨"§ 2, stk. 2", "243", 1⟩, ⟨"§ 2, stk. 2", "244", 1⟩, ⟨"§ 2, stk. 2", "244", 5⟩, ⟨"§ 2, stk. 2", "245", 7⟩, ⟨"§ 2, stk. 2", "245", 8⟩, ⟨"§ 2, stk. 2", "246", 1⟩, ⟨"§ 2, stk. 2", "246", 5⟩, ⟨"§ 2, stk. 2", "247", 4⟩, ⟨"§ 2, stk. 2", "247", 2⟩, ⟨"§ 2, stk. 2", "250", 1⟩, ⟨"§ 2, stk. 2", "251", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 238", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 239", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 241", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 242", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 243", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 246", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 246", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 246", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 247", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 239", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 241", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 243", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 246", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 246", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 247", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 247", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 250", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 251", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190001405
