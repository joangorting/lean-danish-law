import DkLaw.Basic

namespace DkLaw.D.B20180164205
open DkLaw

def law : Law :=
  ⟨"B20180164205", "/eli/lta/2018/1642", "BEKH",
   "Bekendtgørelse om undtagelse af selskaber fra lov om offentlighed i forvaltningen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180164205
