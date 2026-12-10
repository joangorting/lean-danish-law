import DkLaw.Basic

namespace DkLaw.D.B20060948405
open DkLaw

def law : Law :=
  ⟨"B20060948405", "/eli/retsinfo/2006/9484", "BEKH",
   "Teknisk forskrift om ændring af teknisk forskrift om skibe til særlige formål (bevaringsværdige skibe, lystfiskerskie m.v.)", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 2, stk. 3", "3", 6⟩, ⟨"§ 2, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 3", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060948405
