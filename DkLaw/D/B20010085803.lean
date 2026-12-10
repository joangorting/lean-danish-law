import DkLaw.Basic

namespace DkLaw.D.B20010085803
open DkLaw

def law : Law :=
  ⟨"B20010085803", "/eli/lta/2001/858", "ANDH",
   "Anordning om fastsættelse af sommertid fra og med år 2002", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010085803
