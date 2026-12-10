import DkLaw.Basic

namespace DkLaw.D.B20160097805
open DkLaw

def law : Law :=
  ⟨"B20160097805", "/eli/lta/2016/978", "BEKH",
   "Bekendtgørelse om anerkendelse af udenlandske erhvervsmæssige kvalifikationer som underviser i dansk som andetsprog for voksne udlændinge", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 7, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 6, stk. 5", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160097805
