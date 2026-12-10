import DkLaw.Basic

namespace DkLaw.D.B20190009905
open DkLaw

def law : Law :=
  ⟨"B20190009905", "/eli/lta/2019/99", "BEKH",
   "Bekendtgørelse om optagelse på valglisten til kommunale og regionale valg af statsborgere i en af de øvrige medlemsstater i Den Europæiske Union, der er registreret i Udenrigsministeriets protokol (EU", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "2", 3⟩, ⟨"§ 1, stk. 1", "2", 4⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "2", 2⟩, ⟨"§ 1, stk. 2", "2", 3⟩, ⟨"§ 1, stk. 2", "2", 5⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 5", "1", 2⟩, ⟨"§ 3", "2", 4⟩, ⟨"§ 3", "2", 5⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "2", 4⟩, ⟨"§ 6, stk. 1", "2", 5⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 5", "1", 0⟩, ⟨"§ 11, stk. 5", "5", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 2", "8", 0⟩, ⟨"§ 13, stk. 3", "11", 0⟩, ⟨"§ 13, stk. 3", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190009905
