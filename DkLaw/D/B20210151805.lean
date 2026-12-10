import DkLaw.Basic

namespace DkLaw.D.B20210151805
open DkLaw

def law : Law :=
  ⟨"B20210151805", "/eli/lta/2021/1518", "BEKH",
   "Bekendtgørelse om kompensation for tab ved aflysning af større kultur- og idrætsarrangementer fra maj 2021 til og med juni 2021 som følge af covid-19-afværgeforanstaltninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 7, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 10, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 8", "8", 0⟩, ⟨"§ 6, stk. 8", "6", 7⟩, ⟨"§ 6, stk. 8", "6", 3⟩, ⟨"§ 6, stk. 8", "6", 4⟩, ⟨"§ 6, stk. 8", "6", 5⟩, ⟨"§ 6, stk. 8", "6", 6⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 3", "12", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "1", 3⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 2", "11", 2⟩, ⟨"§ 11, stk. 3", "6", 4⟩, ⟨"§ 11, stk. 3", "6", 5⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 14, stk. 2", "6", 4⟩, ⟨"§ 14, stk. 2", "6", 5⟩, ⟨"§ 14, stk. 6", "14", 4⟩, ⟨"§ 14, stk. 6", "14", 5⟩, ⟨"§ 14, stk. 7", "14", 6⟩, ⟨"§ 15, stk. 1", "14", 7⟩, ⟨"§ 15, stk. 2", "6", 1⟩, ⟨"§ 16, stk. 3", "6", 4⟩, ⟨"§ 16, stk. 3", "6", 5⟩, ⟨"§ 16, stk. 4", "6", 10⟩, ⟨"§ 16, stk. 6", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 5⟩, ⟨"§ 17, stk. 4", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210151805
