import DkLaw.Basic

namespace DkLaw.D.A19970040630
open DkLaw

def law : Law :=
  ⟨"A19970040630", "/eli/lta/1997/406", "LOVH",
   "Lov om ophævelse af lov om bidrag til udgifterne ved brandvæsenet i København og lov vedrørende den kommunale beskatning af faste ejendomme i Frederiksberg Kommune og om ændring af lov om beskatning t", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 5, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "11", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 5, stk. 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19970040630
