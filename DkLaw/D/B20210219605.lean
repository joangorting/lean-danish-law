import DkLaw.Basic

namespace DkLaw.D.B20210219605
open DkLaw

def law : Law :=
  ⟨"B20210219605", "/eli/lta/2021/2196", "BEKH",
   "Bekendtgørelse om fusioner af andelskasser, sparekasser og aktieselskaber, som har tilladelse til at drive pengeinstitutvirksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "236", 0⟩, ⟨"§ 2, stk. 1", "237", 0⟩, ⟨"§ 2, stk. 1", "238", 1⟩, ⟨"§ 2, stk. 1", "239", 1⟩, ⟨"§ 2, stk. 1", "239", 3⟩, ⟨"§ 2, stk. 1", "241", 1⟩, ⟨"§ 2, stk. 1", "242", 0⟩, ⟨"§ 2, stk. 1", "243", 0⟩, ⟨"§ 2, stk. 1", "244", 1⟩, ⟨"§ 2, stk. 1", "244", 3⟩, ⟨"§ 2, stk. 1", "244", 5⟩, ⟨"§ 2, stk. 1", "244", 6⟩, ⟨"§ 2, stk. 1", "245", 1⟩, ⟨"§ 2, stk. 1", "245", 4⟩, ⟨"§ 2, stk. 1", "246", 1⟩, ⟨"§ 2, stk. 1", "247", 1⟩, ⟨"§ 2, stk. 1", "247", 2⟩, ⟨"§ 2, stk. 1", "247", 3⟩, ⟨"§ 2, stk. 1", "248", 1⟩, ⟨"§ 2, stk. 1", "249", 0⟩, ⟨"§ 2, stk. 1", "250", 1⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 1", "249", 1⟩, ⟨"§ 3, stk. 3", "237", 3⟩, ⟨"§ 3, stk. 3", "238", 1⟩, ⟨"§ 3, stk. 3", "241", 4⟩, ⟨"§ 3, stk. 3", "249", 0⟩, ⟨"§ 3, stk. 3", "250", 1⟩, ⟨"§ 3, stk. 3", "241", 1⟩, ⟨"§ 3, stk. 3", "245", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "8", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "9", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 236", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 237", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 238", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 239", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 239", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 241", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 242", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 243", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 244", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 245", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 246", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 247", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 247", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 247", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 248", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 249", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 250", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 249", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 237", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 238", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 241", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 249", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 250", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 241", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 245", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210219605
