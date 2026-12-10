import DkLaw.Basic

namespace DkLaw.D.B20210164605
open DkLaw

def law : Law :=
  ⟨"B20210164605", "/eli/lta/2021/1646", "BEKH",
   "Bekendtgørelse om kompensation til leverandører til større arrangementer, der er aflyst, udskudt eller væsentlig ændret som følge af COVID-19-afværgeforanstaltninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 8, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 3⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "6", 0⟩, ⟨"§ 9", "1", 2⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "7", 5⟩, ⟨"§ 11, stk. 2", "20", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "20", 0⟩, ⟨"§ 11, stk. 4", "7", 7⟩, ⟨"§ 11, stk. 4", "7", 8⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 2", "7", 7⟩, ⟨"§ 13, stk. 2", "7", 8⟩, ⟨"§ 13, stk. 6", "11", 0⟩, ⟨"§ 13, stk. 7", "13", 2⟩, ⟨"§ 13, stk. 7", "13", 4⟩, ⟨"§ 13, stk. 7", "13", 5⟩, ⟨"§ 13, stk. 8", "13", 7⟩, ⟨"§ 14, stk. 1", "13", 8⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "11", 4⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 2", "7", 6⟩, ⟨"§ 17, stk. 2", "7", 7⟩, ⟨"§ 17, stk. 2", "7", 8⟩, ⟨"§ 18, stk. 3", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210164605
