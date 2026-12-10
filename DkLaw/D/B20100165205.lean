import DkLaw.Basic

namespace DkLaw.D.B20100165205
open DkLaw

def law : Law :=
  ⟨"B20100165205", "/eli/lta/2010/1652", "BEKH",
   "Bekendtgørelse for Færøerne om de organisatoriske krav til og betingelserne for drift af virksomhed som værdipapirhandler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "18", 2⟩, ⟨"§ 7, stk. 1", "18", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 2", "2", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "16", 5⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 1", "4", 2⟩, ⟨"§ 19, stk. 1", "5", 1⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "7", 1⟩, ⟨"§ 19, stk. 1", "7", 2⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "13", 1⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 1", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100165205
