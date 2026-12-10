import DkLaw.Basic

namespace DkLaw.D.B20200079205
open DkLaw

def law : Law :=
  ⟨"B20200079205", "/eli/lta/2020/792", "BEKH",
   "Bekendtgørelse om kompensation for tab ved aflysning af større arrangementer som følge af COVID-19-afværgeforanstaltninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 7, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 3", "15", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "15", 0⟩, ⟨"§ 8, stk. 4", "5", 4⟩, ⟨"§ 8, stk. 4", "5", 5⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 11, stk. 2", "5", 4⟩, ⟨"§ 11, stk. 2", "5", 5⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 5⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 12, stk. 1", "11", 7⟩, ⟨"§ 12, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 3", "5", 4⟩, ⟨"§ 13, stk. 3", "5", 5⟩, ⟨"§ 16, stk. 5", "8", 1⟩, ⟨"§ 16, stk. 6", "8", 1⟩, ⟨"§ 16, stk. 7", "5", 4⟩, ⟨"§ 16, stk. 7", "5", 5⟩, ⟨"§ 16, stk. 7", "8", 4⟩, ⟨"§ 16, stk. 7", "11", 2⟩, ⟨"§ 16, stk. 7", "13", 3⟩, ⟨"§ 16, stk. 7", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200079205
