import DkLaw.Basic

namespace DkLaw.D.B20170105105
open DkLaw

def law : Law :=
  ⟨"B20170105105", "/eli/lta/2017/1051", "BEKH",
   "Bekendtgørelse for Færøerne om sikkerhedsforanstaltninger til beskyttelse af personoplysninger, som behandles for den del af den offentlige forvaltning, der henhører under rigsmyndighederne", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 10, stk. 1", "2", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 16", "11", 0⟩, ⟨"§ 17, stk. 1", "11", 2⟩, ⟨"§ 17, stk. 1", "11", 3⟩, ⟨"§ 17, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170105105
