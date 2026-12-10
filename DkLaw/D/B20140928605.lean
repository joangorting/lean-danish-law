import DkLaw.Basic

namespace DkLaw.D.B20140928605
open DkLaw

def law : Law :=
  ⟨"B20140928605", "/eli/retsinfo/2014/9286", "BEKH",
   "Bestemmelser om flyvning med udenlandske statsluftfartøjer (BL 10-2) Udgave 3, 22. marts 2013", "BL 10-2, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140928605
