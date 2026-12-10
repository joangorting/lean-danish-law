import DkLaw.Basic

namespace DkLaw.D.B20200987605
open DkLaw

def law : Law :=
  ⟨"B20200987605", "/eli/retsinfo/2020/9876", "BEKH",
   "BL 2-4 Bestemmelser om gennemførelse af forordning nr. 1321/2014 om vedvarende luftdygtighed af luftfartøjer og luftfartøjsmateriel, -dele og -apparatur og om godkendelse af organisationer og personal", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200987605
