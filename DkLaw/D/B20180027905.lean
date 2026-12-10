import DkLaw.Basic

namespace DkLaw.D.B20180027905
open DkLaw

def law : Law :=
  ⟨"B20180027905", "/eli/lta/2018/279", "BEKH",
   "Bekendtgørelse om optagelse på valglisten til Europa-Parlamentsvalg i Danmark af statsborgere i en af de øvrige medlemsstater i Den Europæiske Union registreret i Udenrigsministeriets protokol (EU-dip", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "2", 3⟩, ⟨"§ 1, stk. 1", "2", 4⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "2", 2⟩, ⟨"§ 1, stk. 2", "2", 3⟩, ⟨"§ 1, stk. 2", "2", 5⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 5", "1", 2⟩, ⟨"§ 3", "2", 4⟩, ⟨"§ 3", "2", 5⟩, ⟨"§ 4, stk. 1", "5", 2⟩, ⟨"§ 4, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 1", "2", 4⟩, ⟨"§ 6, stk. 1", "2", 5⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 5", "1", 0⟩, ⟨"§ 11, stk. 5", "5", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 2", "8", 0⟩, ⟨"§ 13, stk. 3", "11", 0⟩, ⟨"§ 13, stk. 3", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 15", "5", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17", "2", 3⟩, ⟨"§ 17", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180027905
