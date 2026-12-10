import DkLaw.Basic

namespace DkLaw.D.B20240147905
open DkLaw

def law : Law :=
  ⟨"B20240147905", "/eli/lta/2024/1479", "BEKH",
   "Bekendtgørelse om fusion af gensidige forsikringsselskaber eller af tværgående pensionskasser m.fl.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "237", 0⟩, ⟨"§ 2, stk. 1", "238", 1⟩, ⟨"§ 2, stk. 1", "239", 1⟩, ⟨"§ 2, stk. 1", "241", 2⟩, ⟨"§ 2, stk. 1", "241", 3⟩, ⟨"§ 2, stk. 1", "242", 0⟩, ⟨"§ 2, stk. 1", "243", 0⟩, ⟨"§ 2, stk. 1", "244", 0⟩, ⟨"§ 2, stk. 1", "245", 1⟩, ⟨"§ 2, stk. 1", "245", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "237", 1⟩, ⟨"§ 3, stk. 1", "237", 3⟩, ⟨"§ 3, stk. 1", "237", 4⟩, ⟨"§ 3, stk. 1", "238", 1⟩, ⟨"§ 3, stk. 1", "239", 1⟩, ⟨"§ 3, stk. 1", "240", 0⟩, ⟨"§ 3, stk. 1", "241", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 238", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 239", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 241", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 241", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 242", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 243", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 238", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 239", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 240", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 241", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240147905
