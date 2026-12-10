import DkLaw.Basic

namespace DkLaw.D.A20210171129
open DkLaw

def law : Law :=
  ⟨"A20210171129", "/eli/lta/2021/1711", "LBKH",
   "Bekendtgørelse af strandingsloven", "Strandingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "64", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 5", "2", 0⟩, ⟨"§ 4, stk. 4", "228", 0⟩, ⟨"§ 4, stk. 4", "229", 0⟩, ⟨"§ 4, stk. 6", "3", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 3", "228", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 3", "3", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18", "4", 0⟩, ⟨"§ 18", "2", 0⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 19", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 2", "§ 64", "missing_para"⟩, ⟨"§ 4, stk. 4", "§ 228", "missing_para"⟩, ⟨"§ 4, stk. 4", "§ 229", "missing_para"⟩, ⟨"§ 13, stk. 3", "§ 228", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210171129
