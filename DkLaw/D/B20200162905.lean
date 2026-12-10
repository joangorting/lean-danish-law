import DkLaw.Basic

namespace DkLaw.D.B20200162905
open DkLaw

def law : Law :=
  ⟨"B20200162905", "/eli/lta/2020/1629", "BEKH",
   "Bekendtgørelse om fordeling af administrationsbidrag og tab vedrørende ydelser og tilskud på sagsområder, som er overført fra kommunerne til Udbetaling Danmark", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200162905
