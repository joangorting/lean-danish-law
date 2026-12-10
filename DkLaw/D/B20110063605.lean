import DkLaw.Basic

namespace DkLaw.D.B20110063605
open DkLaw

def law : Law :=
  ⟨"B20110063605", "/eli/lta/2011/636", "BEKH",
   "Bekendtgørelse om kerneopgaver i investeringsforeninger m.v. og investeringsforvaltningsselskaber samt meddelelse om aftaler om delegation", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110063605
