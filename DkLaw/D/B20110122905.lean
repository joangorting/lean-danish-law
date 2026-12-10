import DkLaw.Basic

namespace DkLaw.D.B20110122905
open DkLaw

def law : Law :=
  ⟨"B20110122905", "/eli/lta/2011/1229", "BEKH",
   "Bekendtgørelse om aftale om energieffektivisering og statstilskud til dækning af udgifter til energispareafgift i visse virksomheder", "Energiaftalebekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 5, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf))) "36" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 1", "15", 3⟩, ⟨"§ 18, stk. 2", "26", 2⟩, ⟨"§ 18, stk. 2", "27", 1⟩, ⟨"§ 18, stk. 4", "10", 2⟩, ⟨"§ 23", "22", 4⟩, ⟨"§ 24, stk. 3", "1", 2⟩, ⟨"§ 24, stk. 3", "27", 4⟩, ⟨"§ 27, stk. 1", "26", 3⟩, ⟨"§ 27, stk. 2", "1", 2⟩, ⟨"§ 27, stk. 3", "1", 2⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 27, stk. 4", "1", 2⟩, ⟨"§ 28, stk. 1", "28", 2⟩, ⟨"§ 28, stk. 2", "27", 2⟩, ⟨"§ 28, stk. 2", "27", 3⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 30, stk. 1", "17", 0⟩, ⟨"§ 31, stk. 2", "36", 0⟩, ⟨"§ 36, stk. 2", "15", 1⟩, ⟨"§ 37, stk. 1", "1", 5⟩, ⟨"§ 37, stk. 1", "30", 0⟩, ⟨"§ 37, stk. 1", "31", 0⟩, ⟨"§ 38, stk. 1", "17", 0⟩, ⟨"§ 38, stk. 1", "34", 0⟩, ⟨"§ 38, stk. 2", "38", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110122905
