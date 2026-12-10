import DkLaw.Basic

namespace DkLaw.D.B19670046005
open DkLaw

def law : Law :=
  ⟨"B19670046005", "/eli/lta/1967/460", "BEKH",
   "Bekendtgørelse om fredning af Hammerknuden", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 2", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 4", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19670046005
