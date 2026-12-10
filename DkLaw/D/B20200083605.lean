import DkLaw.Basic

namespace DkLaw.D.B20200083605
open DkLaw

def law : Law :=
  ⟨"B20200083605", "/eli/lta/2020/836", "BEKH",
   "Bekendtgørelse om kompensation for tab ved aflysning af større kultur- og idrætsarrangementer som følge af COVID-19-afværgeforanstaltninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 7, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 4", "6", 0⟩, ⟨"§ 10, stk. 4", "6", 1⟩, ⟨"§ 10, stk. 4", "6", 2⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 6", "12", 4⟩, ⟨"§ 12, stk. 6", "12", 5⟩, ⟨"§ 12, stk. 7", "12", 6⟩, ⟨"§ 13, stk. 1", "12", 7⟩, ⟨"§ 13, stk. 2", "5", 1⟩, ⟨"§ 14, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200083605
