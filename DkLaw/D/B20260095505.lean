import DkLaw.Basic

namespace DkLaw.D.B20260095505
open DkLaw

def law : Law :=
  ⟨"B20260095505", "/eli/lta/2026/955", "BEKH",
   "Bekendtgørelse om vedtægter for organisering af trafikselskaber (standardvedtægt)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 1, stk. 2", "13", 0⟩, ⟨"§ 1, stk. 2", "14", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 2", "19", 0⟩, ⟨"§ 1, stk. 2", "23", 0⟩, ⟨"§ 1, stk. 2", "27", 0⟩, ⟨"§ 1, stk. 2", "33", 0⟩, ⟨"§ 1, stk. 3", "27", 0⟩, ⟨"§ 2, stk. 2", "2", 0⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "11", 0⟩, ⟨"§ 2, stk. 2", "13", 0⟩, ⟨"§ 2, stk. 2", "14", 0⟩, ⟨"§ 2, stk. 2", "16", 0⟩, ⟨"§ 2, stk. 2", "19", 0⟩, ⟨"§ 2, stk. 2", "23", 0⟩, ⟨"§ 2, stk. 2", "27", 0⟩, ⟨"§ 2, stk. 2", "35", 0⟩, ⟨"§ 2, stk. 3", "27", 0⟩, ⟨"§ 2, stk. 3", "29", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 8", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 11", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 13", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 14", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 19", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 23", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 27", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 33", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 27", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 8", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 11", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 13", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 14", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 19", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 23", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 27", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 35", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 27", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 29", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260095505
