import DkLaw.Basic

namespace DkLaw.D.B20040114605
open DkLaw

def law : Law :=
  ⟨"B20040114605", "/eli/lta/2004/1146", "BEKH",
   "Bekendtgørelse om standardreglement for overholdelse af orden i danske erhvervshavne", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 4⟩, ⟨"§ 3, stk. 1", "3", 5⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 1", "4", 2⟩, ⟨"§ 3, stk. 1", "4", 3⟩, ⟨"§ 3, stk. 1", "4", 5⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "15", 0⟩, ⟨"§ 3, stk. 1", "19", 0⟩, ⟨"§ 3, stk. 1", "21", 0⟩, ⟨"§ 3, stk. 1", "22", 2⟩, ⟨"§ 3, stk. 1", "23", 0⟩, ⟨"§ 3, stk. 1", "24", 0⟩, ⟨"§ 3, stk. 1", "26", 0⟩, ⟨"§ 3, stk. 1", "27", 3⟩, ⟨"§ 3, stk. 1", "28", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 1, stk. 4", "stk_out_of_range"⟩, ⟨"§ 3, stk. 1", "§ 3, stk. 5", "stk_out_of_range"⟩, ⟨"§ 3, stk. 1", "§ 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3, stk. 1", "§ 4, stk. 5", "stk_out_of_range"⟩, ⟨"§ 3, stk. 1", "§ 5", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 15", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 23", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 24", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 26", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 27", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 28", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040114605
