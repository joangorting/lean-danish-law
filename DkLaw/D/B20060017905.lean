import DkLaw.Basic

namespace DkLaw.D.B20060017905
open DkLaw

def law : Law :=
  ⟨"B20060017905", "/eli/lta/2006/179", "BEKH",
   "Bekendtgørelse for Færøerne om meddelelse, indberetning og offentliggørelse af ledende medarbejderes transaktioner, insiderlister, underretning om mistænkelige transaktioner, indikationer på kursmanip", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060017905
