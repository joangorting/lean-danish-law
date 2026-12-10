import DkLaw.Basic

namespace DkLaw.D.B20250161605
open DkLaw

def law : Law :=
  ⟨"B20250161605", "/eli/lta/2025/1616", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser til krav i forordninger om professionelle brugeres føring af registre over brug af plantebeskyttelsesmidler og indberetning af statistiske oplysninger om anv", "Sprøjtejournalbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 2⟩, ⟨"§ 2", "3", 3⟩, ⟨"§ 2", "3", 4⟩, ⟨"§ 2", "3", 6⟩, ⟨"§ 2", "3", 7⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "4", 2⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 2", "4", 4⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "4", 3⟩, ⟨"§ 5, stk. 3", "4", 4⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7", "3", 2⟩, ⟨"§ 7", "3", 3⟩, ⟨"§ 7", "3", 6⟩, ⟨"§ 7", "3", 7⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 9, stk. 1", "3", 2⟩, ⟨"§ 9, stk. 1", "3", 3⟩, ⟨"§ 9, stk. 1", "3", 4⟩, ⟨"§ 9, stk. 1", "3", 6⟩, ⟨"§ 9, stk. 1", "3", 7⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 3", "3", 2⟩, ⟨"§ 10, stk. 5", "3", 5⟩, ⟨"§ 10, stk. 5", "3", 6⟩, ⟨"§ 10, stk. 5", "3", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250161605
