import DkLaw.Basic

namespace DkLaw.D.B20200117405
open DkLaw

def law : Law :=
  ⟨"B20200117405", "/eli/lta/2020/1174", "BEKH",
   "Bekendtgørelse om forebyggelse og inddæmmelse af udbredelse af covid-19 på Kriminalforsorgen i Grønlands område", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "25", 0⟩, ⟨"§ 5", "25", 0⟩, ⟨"§ 7", "25", 0⟩, ⟨"§ 9, stk. 1", "25", 0⟩, ⟨"§ 11", "25", 0⟩, ⟨"§ 13, stk. 1", "25", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15", "25", 0⟩, ⟨"§ 17, stk. 1", "25", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19", "25", 0⟩, ⟨"§ 21, stk. 1", "25", 0⟩, ⟨"§ 23", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200117405
