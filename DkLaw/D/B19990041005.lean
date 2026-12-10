import DkLaw.Basic

namespace DkLaw.D.B19990041005
open DkLaw

def law : Law :=
  ⟨"B19990041005", "/eli/lta/1999/410", "BEKH",
   "Bekendtgørelse om fritagelse for indberetning af acontoudlodninger fra dødsboer m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990041005
