import DkLaw.Basic

namespace DkLaw.D.B20150149805
open DkLaw

def law : Law :=
  ⟨"B20150149805", "/eli/lta/2015/1498", "BEKH",
   "Bekendtgørelse om anerkendelse af erhvervsmæssige kvalifikationer inden for opdræt af henholdsvis ræve, fjervildt, hjortedyr og strudsefugle", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 2⟩, ⟨"§ 1", "2", 3⟩, ⟨"§ 1", "2", 4⟩, ⟨"§ 1", "2", 5⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 8", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150149805
