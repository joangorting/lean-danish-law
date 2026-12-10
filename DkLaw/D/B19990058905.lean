import DkLaw.Basic

namespace DkLaw.D.B19990058905
open DkLaw

def law : Law :=
  ⟨"B19990058905", "/eli/lta/1999/589", "BEKH",
   "Bekendtgørelse om forretningsorden for Dommerudnævnelsesrådet", "",
   (.node (.node (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf)) "16" ⟨"active", 3, []⟩ (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "4", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 17, stk. 3", "19", 0⟩, ⟨"§ 19, stk. 3", "20", 0⟩, ⟨"§ 19, stk. 3", "14", 2⟩, ⟨"§ 19, stk. 3", "14", 3⟩, ⟨"§ 19, stk. 3", "14", 4⟩, ⟨"§ 19, stk. 3", "21", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 23", "24", 0⟩, ⟨"§ 23", "14", 1⟩, ⟨"§ 23", "15", 0⟩, ⟨"§ 23", "18", 0⟩, ⟨"§ 23", "19", 0⟩, ⟨"§ 23", "25", 0⟩, ⟨"§ 25, stk. 1", "26", 0⟩, ⟨"§ 25, stk. 2", "27", 0⟩, ⟨"§ 25, stk. 2", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 4", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 10", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 11", "missing_para"⟩, ⟨"§ 13, stk. 1", "§ 14", "missing_para"⟩, ⟨"§ 13, stk. 1", "§ 18", "missing_para"⟩, ⟨"§ 17, stk. 2", "§ 18", "missing_para"⟩, ⟨"§ 19, stk. 3", "§ 20", "missing_para"⟩, ⟨"§ 19, stk. 3", "§ 14", "missing_para"⟩, ⟨"§ 19, stk. 3", "§ 14", "missing_para"⟩, ⟨"§ 19, stk. 3", "§ 14", "missing_para"⟩, ⟨"§ 19, stk. 3", "§ 21", "missing_para"⟩, ⟨"§ 23", "§ 24", "missing_para"⟩, ⟨"§ 23", "§ 14", "missing_para"⟩, ⟨"§ 23", "§ 18", "missing_para"⟩, ⟨"§ 25, stk. 1", "§ 26", "missing_para"⟩, ⟨"§ 25, stk. 2", "§ 27", "missing_para"⟩, ⟨"§ 25, stk. 2", "§ 28", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990058905
