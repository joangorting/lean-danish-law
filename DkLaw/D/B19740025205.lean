import DkLaw.Basic

namespace DkLaw.D.B19740025205
open DkLaw

def law : Law :=
  ⟨"B19740025205", "/eli/lta/1974/252", "BEKH",
   "Bekendtgørelse om brandværnsforanstaltninger i ældre hoteller m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "5", 2⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19740025205
