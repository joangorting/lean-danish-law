import DkLaw.Basic

namespace DkLaw.D.A20190077729
open DkLaw

def law : Law :=
  ⟨"A20190077729", "/eli/lta/2019/777", "LBKH",
   "Bekendtgørelse af lov om Haagerbørnebeskyttelseskonventionen", "Haagerbørnebeskyttelseskonventionsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 3", "1", 0⟩, ⟨"§ 15, stk. 3", "6", 0⟩, ⟨"§ 15, stk. 3", "7", 0⟩, ⟨"§ 15, stk. 3", "8", 0⟩, ⟨"§ 15, stk. 3", "11", 0⟩, ⟨"§ 16, stk. 2", "1", 0⟩, ⟨"§ 16, stk. 2", "8", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190077729
