import DkLaw.Basic

namespace DkLaw.D.B20230033605
open DkLaw

def law : Law :=
  ⟨"B20230033605", "/eli/lta/2023/336", "BEKH",
   "Bekendtgørelse om afskrivning af visse renter af fordringer, der er dannet i Skatteforvaltningens køretøjsregister (Det Digitale MotorRegister, DMR)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230033605
