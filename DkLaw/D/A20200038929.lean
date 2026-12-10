import DkLaw.Basic

namespace DkLaw.D.A20200038929
open DkLaw

def law : Law :=
  ⟨"A20200038929", "/eli/lta/2020/389", "LBKH",
   "Bekendtgørelse af lov om Handelsflådens Arbejdsmiljø- og Velfærdsråd", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf) "8 a" ⟨"active", 3, []⟩ (.node (.node .leaf "8 b" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 4, stk. 3", "1", 3⟩, ⟨"§ 4, stk. 3", "5", 0⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 1", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200038929
