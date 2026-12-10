import DkLaw.Basic

namespace DkLaw.D.B20110123005
open DkLaw

def law : Law :=
  ⟨"B20110123005", "/eli/lta/2011/1230", "BEKH",
   "Bekendtgørelse om proms- og rumvarmekriteriet i forbindelse med aftale om energieffektivisering og statstilskud til dækning af udgifter til energispareafgift til proces og kuldioxidafgift, energispare", "Promsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 4⟩, ⟨"§ 2, stk. 1", "6", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "6", 2⟩, ⟨"§ 4", "1", 3⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "15", 1⟩, ⟨"§ 6, stk. 3", "2", 1⟩, ⟨"§ 6, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 14", "1", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 2", "1", 3⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 15, stk. 6", "15", 5⟩, ⟨"§ 15, stk. 7", "15", 1⟩, ⟨"§ 15, stk. 7", "15", 2⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "7", 2⟩, ⟨"§ 17, stk. 1", "7", 3⟩, ⟨"§ 17, stk. 1", "8", 2⟩, ⟨"§ 17, stk. 1", "8", 3⟩, ⟨"§ 17, stk. 1", "12", 2⟩, ⟨"§ 17, stk. 1", "13", 2⟩, ⟨"§ 17, stk. 1", "13", 3⟩, ⟨"§ 17, stk. 1", "15", 6⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 3⟩, ⟨"§ 18, stk. 1", "2", 2⟩, ⟨"§ 18, stk. 1", "7", 3⟩, ⟨"§ 18, stk. 1", "16", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110123005
