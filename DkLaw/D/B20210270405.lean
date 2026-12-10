import DkLaw.Basic

namespace DkLaw.D.B20210270405
open DkLaw

def law : Law :=
  ⟨"B20210270405", "/eli/lta/2021/2704", "BEKH",
   "Bekendtgørelse for Grønland om registrering og offentliggørelse af oplysninger om ejere i Erhvervsstyrelsen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "23", 0⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 16, stk. 2", "5", 0⟩, ⟨"§ 16, stk. 2", "8", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "23", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 18, stk. 3", "2", 0⟩, ⟨"§ 18, stk. 3", "7", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 3", "3", 0⟩, ⟨"§ 24, stk. 1", "2", 0⟩, ⟨"§ 24, stk. 1", "7", 0⟩, ⟨"§ 24, stk. 2", "3", 1⟩, ⟨"§ 24, stk. 2", "3", 3⟩, ⟨"§ 24, stk. 3", "5", 0⟩, ⟨"§ 24, stk. 3", "9", 0⟩, ⟨"§ 24, stk. 3", "11", 0⟩, ⟨"§ 24, stk. 3", "13", 0⟩, ⟨"§ 24, stk. 3", "14", 0⟩, ⟨"§ 24, stk. 3", "15", 0⟩, ⟨"§ 24, stk. 3", "16", 0⟩, ⟨"§ 24, stk. 3", "17", 0⟩, ⟨"§ 25, stk. 2", "26", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 27", "1", 0⟩, ⟨"§ 27", "2", 0⟩, ⟨"§ 27", "5", 0⟩, ⟨"§ 27", "7", 0⟩, ⟨"§ 27", "9", 0⟩, ⟨"§ 27", "11", 0⟩, ⟨"§ 27", "13", 0⟩, ⟨"§ 27", "14", 0⟩, ⟨"§ 27", "15", 0⟩, ⟨"§ 27", "16", 1⟩, ⟨"§ 27", "17", 1⟩, ⟨"§ 28, stk. 2", "5", 0⟩, ⟨"§ 28, stk. 2", "7", 1⟩, ⟨"§ 28, stk. 2", "9", 0⟩, ⟨"§ 28, stk. 2", "11", 0⟩, ⟨"§ 28, stk. 2", "13", 0⟩, ⟨"§ 28, stk. 2", "15", 0⟩, ⟨"§ 28, stk. 2", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210270405
