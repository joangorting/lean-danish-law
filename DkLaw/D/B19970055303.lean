import DkLaw.Basic

namespace DkLaw.D.B19970055303
open DkLaw

def law : Law :=
  ⟨"B19970055303", "/eli/lta/1997/553", "ANDH",
   "Anordning om ophævelse af anordning nr. 209 af 17. marts 1997 om ikrafttræden for Færøerne af lov om værdipapirhandel m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970055303
