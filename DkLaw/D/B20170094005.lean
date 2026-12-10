import DkLaw.Basic

namespace DkLaw.D.B20170094005
open DkLaw

def law : Law :=
  ⟨"B20170094005", "/eli/lta/2017/940", "BEKH",
   "Bekendtgørelse om planlægning af byvækst", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170094005
