import DkLaw.Basic

namespace DkLaw.D.B20050019005
open DkLaw

def law : Law :=
  ⟨"B20050019005", "/eli/lta/2005/190", "BEKH",
   "Bekendtgørelse om bevaring og kassation af arkivalier hos Forsvarskommandoen og underlagte myndigheder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050019005
