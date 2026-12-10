import DkLaw.Basic

namespace DkLaw.D.A20150153229
open DkLaw

def law : Law :=
  ⟨"A20150153229", "/eli/lta/2015/1532", "LBKH",
   "Bekendtgørelse af lov om Skjern Å Naturprojekt", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 12, stk. 4", "5", 2⟩, ⟨"§ 12, stk. 4", "5", 3⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 15", "11", 1⟩, ⟨"§ 15", "12", 1⟩, ⟨"§ 15", "13", 1⟩, ⟨"§ 15", "13", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 1", "11", 1⟩, ⟨"§ 18, stk. 1", "12", 1⟩, ⟨"§ 18, stk. 1", "11", 2⟩, ⟨"§ 18, stk. 1", "12", 2⟩, ⟨"§ 18, stk. 1", "13", 1⟩, ⟨"§ 18, stk. 2", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150153229
