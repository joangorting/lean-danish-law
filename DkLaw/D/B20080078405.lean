import DkLaw.Basic

namespace DkLaw.D.B20080078405
open DkLaw

def law : Law :=
  ⟨"B20080078405", "/eli/lta/2008/784", "BEKH",
   "Bekendtgørelse for Grønland om selskabers forpligtelser ved registrering af børsnoterede konvertible gældsbreve i Værdipapircentralen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080078405
