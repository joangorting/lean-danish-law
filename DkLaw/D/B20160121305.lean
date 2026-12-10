import DkLaw.Basic

namespace DkLaw.D.B20160121305
open DkLaw

def law : Law :=
  ⟨"B20160121305", "/eli/lta/2016/1213", "BEKH",
   "Bekendtgørelse om gebyrer for ekspedition af Udbetaling Danmarks statslige finansforvaltningsopgaver vedrørende fiskeribanklån", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160121305
