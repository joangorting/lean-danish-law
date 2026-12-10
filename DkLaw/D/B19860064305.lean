import DkLaw.Basic

namespace DkLaw.D.B19860064305
open DkLaw

def law : Law :=
  ⟨"B19860064305", "/eli/lta/1986/643", "BEKH",
   "Bekendtgørelse om ansættelse og afskedigelse af tjenestemænd i lønramme 1-35 i ministeriet for offentlige arbejder", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19860064305
