import DkLaw.Basic

namespace DkLaw.D.B20060136005
open DkLaw

def law : Law :=
  ⟨"B20060136005", "/eli/lta/2006/1360", "BEKH",
   "Bekendtgørelse om optagelse af kostelever og om elevbetaling for kostophold ved institutioner for uddannelsen til studentereksamen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 3", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060136005
