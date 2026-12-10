import DkLaw.Basic

namespace DkLaw.D.B20050910305
open DkLaw

def law : Law :=
  ⟨"B20050910305", "/eli/retsinfo/2005/9103", "BEKH",
   "Bestemmelser om forholdsregler til nedsættelse af kollisionsrisikoen mellem luftfartøjer og fugle/pattedyr på flyvepladser BL 3-16, 4. udgave", "BL 3-16, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050910305
