import DkLaw.Basic

namespace DkLaw.D.B20190154705
open DkLaw

def law : Law :=
  ⟨"B20190154705", "/eli/lta/2019/1547", "BEKH",
   "Bekendtgørelse om digital adgang til ejendomsoplysninger i forbindelse med ejendomshandel m.v.", "DIADEM-bekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190154705
