import DkLaw.Basic

namespace DkLaw.D.B20200172605
open DkLaw

def law : Law :=
  ⟨"B20200172605", "/eli/lta/2020/1726", "BEKH",
   "Bekendtgørelse om frister og offentliggørelse ved fastsættelse af lokale elevfordelingsregler for skoleåret 2021/22", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200172605
