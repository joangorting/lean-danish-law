import DkLaw.Basic

namespace DkLaw.D.B20190162005
open DkLaw

def law : Law :=
  ⟨"B20190162005", "/eli/lta/2019/1620", "BEKH",
   "Bekendtgørelse om frister og offentliggørelse ved fastsættelse af lokale elevfordelingsregler for skoleåret 2020/21", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190162005
